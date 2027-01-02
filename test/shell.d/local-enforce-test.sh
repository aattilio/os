#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

# --- Level 1: Git policy filter (.github/scripts/enforce-local-policy.sh) ---
repo="$scratch/repo"
mkdir -p "$repo/shell/plugins/dock" "$repo/bin" "$repo/default/hypr/apps" \
  "$repo/default/hypr/toggles" "$repo/default/uwsm/env.d" "$repo/install" \
  "$repo/default/nautilus-python/extensions" "$repo/default/themed" \
  "$repo/install/user/first-run" "$repo/test/shell.d/fixtures/dock-menu" \
  "$repo/themes/tokyo-night" "$repo/default/omarchy" "$repo/default/i18n/en" \
  "$repo/default/pacman" "$repo/default/regions/cn/pacman" \
  "$repo/default/python" "$repo/.github/local-policy"
cp "$ROOT/default/python/i18n-sync.py" "$repo/default/python/"
cp "$ROOT/.github/local-policy/removed-paths" "$ROOT/.github/local-policy/removed-packages" \
  "$ROOT/.github/local-policy/menu.json" "$repo/.github/local-policy/"
touch "$repo/shell/plugins/dock/DockWindow.qml" "$repo/bin/omarchy-dock" \
  "$repo/bin/omarchy-refresh-dock" "$repo/default/hypr/toggles/dock-glassy.lua" \
  "$repo/bin/omarchy-theme-set-gnome" \
  "$repo/default/nautilus-python/extensions/localsend.py" \
  "$repo/default/themed/qtengine.colors.tpl" \
  "$repo/install/user/first-run/gtk-primary-paste.sh" \
  "$repo/test/shell.d/fixtures/dock-menu/shell.qml" \
  "$repo/test/shell.d/ollama-apple-install-test.sh" \
  "$repo/themes/tokyo-night/preview.png" "$repo/default/omarchy/theme-preview.png" \
  "$repo/bin/omarchy-theme-preview-generate" \
  "$repo/bin/omarchy-channel-set" \
  "$repo/default/pacman/pacman-stable.conf" \
  "$repo/default/regions/cn/pacman/omarchy-edge.prepend" \
  "$repo/test/shell.d/channel-test.sh"
printf 'o.window("foo", { float = true })\n' >"$repo/default/hypr/apps/foo.lua"
printf 'o.window("bar", { idle_inhibit = "always" })\n' >"$repo/default/hypr/windows.lua"
cat >"$repo/default/hypr/workspace-modes.lua" <<'LUA'
local function titlebars_installed()
  local file = io.open(TITLEBARS, "r")
  if not file then
    return false
  end
  file:close()
  return true
end
LUA
printf 'export OMARCHY_WORKSPACE_LAYOUTS="${OMARCHY_WORKSPACE_LAYOUTS:-dwindle,scrolling,floating}"\n' >"$repo/default/uwsm/env.d/10-omarchy"
printf 'git\ngnome-keyring\npapers\nomasecrets\nomarchy-hyprland-titlebars\nqtengine\nnew-upstream-app\n' >"$repo/install/omarchy-base.packages"
printf 'qtengine\nnew-upstream-arm-app\n' >"$repo/install/omarchy-aarch64.packages"
printf '{\n  "update.channel": {"label":"Channel"},\n  "update.channel.stable": {"label":"Stable","when":"true"}\n}\n' >"$repo/default/omarchy/omarchy-menu.jsonc"
printf '{"root":{"label":"Go"},"update.channel":{"label":"Old label"}}\n' >"$repo/default/i18n/en/menu.json"

extra_policy="$scratch/extra-policy"
mkdir -p "$extra_policy"
printf 'extra-removed.txt\n' >"$extra_policy/removed-paths"
printf 'extra-removed-package\n' >"$extra_policy/removed-packages"
touch "$repo/extra-removed.txt"
printf 'extra-removed-package\n' >>"$repo/install/omarchy-base.packages"

bash "$ROOT/.github/scripts/enforce-local-policy.sh" "$repo" "$extra_policy"

node - "$repo/default/omarchy/omarchy-menu.jsonc" <<'JS' || fail "sync removes upstream channel menu entries"
const menu = JSON.parse(require("fs").readFileSync(process.argv[2], "utf8"))
if (menu["update.channel"] || menu["update.channel.stable"]) process.exit(1)
JS
jq -e '.root.label == "Go" and (has("update.channel") | not)' "$repo/default/i18n/en/menu.json" >/dev/null ||
  fail "sync regenerates English labels without channel rows"
[[ ! -e $repo/shell/plugins/dock ]] || fail "dock plugin should be removed"
[[ ! -e $repo/bin/omarchy-dock ]] || fail "omarchy-dock should be removed"
[[ ! -e $repo/bin/omarchy-refresh-dock ]] || fail "omarchy-refresh-dock should be removed"
[[ ! -e $repo/default/hypr/toggles/dock-glassy.lua ]] || fail "dock toggle should be removed"
grep -q "float = false" "$repo/default/hypr/apps/foo.lua" || fail "app float rule should be neutralized"
grep -A2 '^local function titlebars_installed()' "$repo/default/hypr/workspace-modes.lua" | grep 'return false' >/dev/null || fail "compositor titlebars should stay disabled for every window"
grep -q 'o.window(".\*", { float = false })' "$repo/default/hypr/windows.lua" || fail "pure scrolling rule should be enforced"
grep -qx 'export OMARCHY_WORKSPACE_LAYOUTS="${OMARCHY_WORKSPACE_LAYOUTS:-scrolling}"' "$repo/default/uwsm/env.d/10-omarchy" || fail "OMARCHY_WORKSPACE_LAYOUTS should be pinned to scrolling"
! grep -qx "gnome-keyring" "$repo/install/omarchy-base.packages" || fail "gnome-keyring should be blocked"
! grep -qx "papers" "$repo/install/omarchy-base.packages" || fail "papers should be blocked"
! grep -qx "omarchy-hyprland-titlebars" "$repo/install/omarchy-base.packages" || fail "application titlebars should be blocked"
! grep -qx "qtengine" "$repo/install/omarchy-base.packages" || fail "qtengine should stay removed from the base list"
! grep -qx "qtengine" "$repo/install/omarchy-aarch64.packages" || fail "removed packages should be filtered from every platform list"
grep -qx "new-upstream-app" "$repo/install/omarchy-base.packages" || fail "new upstream app should be preserved"
grep -qx "new-upstream-arm-app" "$repo/install/omarchy-aarch64.packages" || fail "new upstream ARM app should be preserved"
[[ ! -e $repo/bin/omarchy-theme-set-gnome ]] || fail "manifest path should stay removed"
[[ ! -e $repo/default/nautilus-python/extensions/localsend.py ]] || fail "manifest path should stay removed"
[[ ! -e $repo/default/themed/qtengine.colors.tpl ]] || fail "manifest path should stay removed"
[[ ! -e $repo/install/user/first-run/gtk-primary-paste.sh ]] || fail "manifest path should stay removed"
[[ ! -e $repo/test/shell.d/fixtures/dock-menu ]] || fail "manifest directory should stay removed"
[[ ! -e $repo/test/shell.d/ollama-apple-install-test.sh ]] || fail "manifest path should stay removed"
[[ ! -e $repo/extra-removed.txt ]] || fail "extra sync manifest path should stay removed"
[[ ! -e $repo/themes/tokyo-night/preview.png ]] || fail "theme preview glob should stay removed"
[[ ! -e $repo/default/omarchy/theme-preview.png ]] || fail "theme preview fallback should stay removed"
[[ ! -e $repo/bin/omarchy-theme-preview-generate ]] || fail "image preview generator should stay removed"
[[ ! -e $repo/bin/omarchy-channel-set ]] || fail "channel command should stay removed"
[[ ! -e $repo/default/pacman/pacman-stable.conf ]] || fail "old pacman template should stay removed"
[[ ! -e $repo/default/regions/cn/pacman/omarchy-edge.prepend ]] || fail "old regional template should stay removed"
[[ ! -e $repo/test/shell.d/channel-test.sh ]] || fail "channel test should stay removed"
! grep -qx "extra-removed-package" "$repo/install/omarchy-base.packages" || fail "extra sync package should stay removed"

# A renamed upstream file must not silently bring a removed feature back: the
# policy pass fails closed until the manifest or the allowlist is updated.
touch "$repo/bin/omarchy-dock-v2"
if bash "$ROOT/.github/scripts/enforce-local-policy.sh" "$repo" "$extra_policy" >/dev/null 2>&1; then
  fail "sync accepts a renamed file of a removed feature"
fi
rm -f "$repo/bin/omarchy-dock-v2"
pass "sync rejects a renamed file of a removed feature"

# --- Level 2: Runtime OS enforcement (bin/omarchy-local-enforce) ---
export HOME="$scratch/home"
export XDG_STATE_HOME="$HOME/.local/state"
toggles="$XDG_STATE_HOME/omarchy/toggles/hypr"
layouts="$XDG_STATE_HOME/omarchy/workspace-layouts"
branding="$HOME/.config/omarchy/branding"
mkdir -p "$toggles" "$layouts" "$branding"

touch "$toggles/dock-glassy.lua" "$toggles/window-opaque.lua" \
  "$toggles/window-glassy.lua" "$toggles/bar-glassy.lua"
printf 'floating\n' >"$layouts/1"
printf 'dwindle\n' >"$layouts/default"
cp "$ROOT/logo.txt" "$branding/screensaver.txt"

stub_bin="$scratch/stub-bin"
mkdir -p "$stub_bin"
cat >"$stub_bin/omarchy-theme-set-glass" <<'STUB'
#!/bin/bash
exit 0
STUB
chmod +x "$stub_bin/omarchy-theme-set-glass"

PATH="$stub_bin:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-local-enforce"

[[ ! -e $toggles/dock-glassy.lua ]] || fail "runtime dock toggle should be removed"
[[ ! -e $toggles/window-opaque.lua ]] || fail "window-opaque.lua should be removed"
[[ ! -e $toggles/window-glassy.lua ]] || fail "window-glassy.lua should be removed"
[[ ! -e $toggles/bar-glassy.lua ]] || fail "bar-glassy.lua should be removed"
[[ $(<"$layouts/1") == "scrolling" ]] || fail "floating workspace should reset to scrolling"
[[ $(<"$layouts/default") == "scrolling" ]] || fail "dwindle default should reset to scrolling"
[[ ! -s $branding/screensaver.txt ]] || fail "the default extended Omarchy logo should be removed from the screensaver"

pass "local two-level sync and runtime enforcement work"

# --- Level 3: CI sync keeps local deletions and local-wins conflicts ---
sync_root="$scratch/sync"
seed="$sync_root/seed"
mkdir -p "$seed/install"
git init -q -b local "$seed"
git -C "$seed" config user.name test
git -C "$seed" config user.email test@example.invalid
printf 'base\n' >"$seed/keep.txt"
printf 'remove me\n' >"$seed/removed.txt"
{
  printf 'base-package\nremoved-package\nkeep-package\n'
  for n in {1..12}; do printf 'package-%s\n' "$n"; done
} >"$seed/install/omarchy-base.packages"
mkdir -p "$seed/.github/scripts/py" "$seed/.github/local-policy"
cp "$ROOT/.github/scripts/enforce-local-policy.sh" "$seed/.github/scripts/"
cp "$ROOT/.github/scripts/py/local-policy-"*.py "$seed/.github/scripts/py/"
cp "$ROOT/.github/local-policy/removed-paths" "$ROOT/.github/local-policy/removed-packages" \
  "$ROOT/.github/local-policy/menu.json" "$seed/.github/local-policy/"
printf 'removed.txt\n' >>"$seed/.github/local-policy/removed-paths"
git -C "$seed" add -A
git -C "$seed" commit -qm base

origin_remote="$sync_root/origin.git"
upstream_remote="$sync_root/upstream.git"
git init -q --bare -b local "$origin_remote"
git init -q --bare -b quattro "$upstream_remote"
git -C "$seed" remote add origin "$origin_remote"
git -C "$seed" remote add upstream "$upstream_remote"
git -C "$seed" push -q origin local
git -C "$seed" push -q upstream local:quattro

git clone -q "$origin_remote" "$sync_root/work"
git -C "$sync_root/work" config user.name test
git -C "$sync_root/work" config user.email test@example.invalid
git clone -q "$upstream_remote" "$sync_root/upstream-work"
git -C "$sync_root/upstream-work" config user.name upstream
git -C "$sync_root/upstream-work" config user.email upstream@example.invalid

git -C "$sync_root/work" rm -q removed.txt
sed -i '/^removed-package$/d' "$sync_root/work/install/omarchy-base.packages"
printf 'local\n' >"$sync_root/work/keep.txt"
git -C "$sync_root/work" add -A
git -C "$sync_root/work" commit -qm 'local deletions and edit'
git -C "$sync_root/work" push -q origin local

printf 'upstream\n' >"$sync_root/upstream-work/removed.txt"
printf 'upstream\n' >"$sync_root/upstream-work/keep.txt"
printf 'new-upstream-arm-app\n' >"$sync_root/upstream-work/install/omarchy-aarch64.packages"
git -C "$sync_root/upstream-work" add -A
git -C "$sync_root/upstream-work" commit -qm 'upstream edits'
git -C "$sync_root/upstream-work" push -q origin quattro

mkdir -p "$sync_root/bin"
printf '#!/bin/bash\nexit 0\n' >"$sync_root/bin/curl"
chmod +x "$sync_root/bin/curl"
export TEST_GIT_BIN
TEST_GIT_BIN=$(command -v git)
cat >"$sync_root/bin/git" <<'SH'
#!/bin/bash
if [[ ${1:-} == "diff" && ${2:-} == "--name-only" && ${3:-} == "--diff-filter=U" && ${4:-} == "-z" ]]; then
  paths=$(mktemp)
  "$TEST_GIT_BIN" "$@" >"$paths" || exit $?
  lock=$("$TEST_GIT_BIN" rev-parse --git-path index.lock)
  : >"$lock"
  cat "$paths"
  sleep 1
  rm -f -- "$lock" "$paths"
else
  exec "$TEST_GIT_BIN" "$@"
fi
SH
chmod +x "$sync_root/bin/git"
export GIT_CONFIG_GLOBAL="$sync_root/gitconfig"
export GIT_CONFIG_SYSTEM=/dev/null

# An unmanaged conflict stops the sync without publishing, so upstream work is
# never silently replaced by the local side.
if (
  cd "$sync_root/work"
  PATH="$sync_root/bin:$PATH" OMARCHY_TEST_UPSTREAM_REMOTE="$upstream_remote" \
    bash "$ROOT/.github/scripts/sync-local.sh"
) >"$sync_root/out" 2>&1; then
  fail "CI sync stops on an unmanaged conflict"
fi
grep -q 'unresolved merge conflicts: keep.txt' "$sync_root/out" ||
  fail "CI sync names the unmanaged conflicting path" "$(cat "$sync_root/out")"
git -C "$sync_root/work" fetch -q origin
[[ $(git -C "$sync_root/work" rev-parse HEAD) == $(git -C "$sync_root/work" rev-parse refs/remotes/origin/local) ]] ||
  fail "CI sync publishes nothing when an unmanaged conflict stops it"
git -C "$sync_root/work" merge --abort
[[ $(<"$sync_root/work/keep.txt") == "local" ]] ||
  fail "CI sync keeps the local file after aborting the conflict"

# Resolve the unmanaged upstream edit, then let the policy handle the remaining
# conflicts: a locally deleted path and a package manifest.
printf 'base\n' >"$sync_root/upstream-work/keep.txt"
printf 'upstream-package\n' >>"$sync_root/upstream-work/install/omarchy-base.packages"
git -C "$sync_root/upstream-work" add -A
git -C "$sync_root/upstream-work" commit -qm 'upstream policy-managed edits'
git -C "$sync_root/upstream-work" push -q origin quattro

(
  cd "$sync_root/work"
  PATH="$sync_root/bin:$PATH" OMARCHY_TEST_UPSTREAM_REMOTE="$upstream_remote" \
    bash "$ROOT/.github/scripts/sync-local.sh"
) >"$sync_root/out" 2>&1 || fail "the local CI sync fails" "$(cat "$sync_root/out")"
[[ $(<"$sync_root/work/keep.txt") == "local" ]] || fail "CI sync does not keep the local file"
[[ ! -e $sync_root/work/removed.txt ]] || fail "CI sync restores a locally deleted path"
! grep -qx "removed-package" "$sync_root/work/install/omarchy-base.packages" ||
  fail "CI sync restores a locally removed package"
grep -qx "upstream-package" "$sync_root/work/install/omarchy-base.packages" ||
  fail "CI sync drops an upstream package addition that conflicted"
grep -qx "new-upstream-arm-app" "$sync_root/work/install/omarchy-aarch64.packages" ||
  fail "CI sync drops an unrelated upstream package addition"
git -C "$sync_root/work" fetch -q origin
[[ $(git -C "$sync_root/work" rev-parse HEAD) == $(git -C "$sync_root/work" rev-parse refs/remotes/origin/local) ]] ||
  fail "CI sync does not publish the enforced local branch"
pass "CI sync resolves only policy conflicts and stops on the rest"

printf 'unpublished\n' >"$sync_root/work/unpublished.txt"
git -C "$sync_root/work" add unpublished.txt
git -C "$sync_root/work" commit -qm unpublished
head_before=$(git -C "$sync_root/work" rev-parse HEAD)
if (
  cd "$sync_root/work"
  PATH="$sync_root/bin:$PATH" OMARCHY_TEST_UPSTREAM_REMOTE="$upstream_remote" \
    bash "$ROOT/.github/scripts/sync-local.sh"
) >"$sync_root/out" 2>&1; then
  fail "CI sync accepts unpublished local commits"
fi
grep -q "unpublished commits" "$sync_root/out" ||
  fail "CI sync does not explain unpublished local commits" "$(cat "$sync_root/out")"
[[ $(git -C "$sync_root/work" rev-parse HEAD) == "$head_before" ]] ||
  fail "CI sync changes an ahead local branch"
git -C "$sync_root/work" reset -q --hard refs/remotes/origin/local
pass "CI sync rejects unpublished local commits without changing HEAD"

git -C "$sync_root/work" reset -q --hard HEAD~1
(
  cd "$sync_root/work"
  PATH="$sync_root/bin:$PATH" OMARCHY_TEST_UPSTREAM_REMOTE="$upstream_remote" \
    bash "$ROOT/.github/scripts/sync-local.sh"
) >"$sync_root/out" 2>&1 || fail "CI sync rejects a clean behind branch" "$(cat "$sync_root/out")"
git -C "$sync_root/work" fetch -q origin
[[ $(git -C "$sync_root/work" rev-parse HEAD) == $(git -C "$sync_root/work" rev-parse refs/remotes/origin/local) ]] ||
  fail "CI sync does not fast-forward a clean behind branch"
pass "CI sync fast-forwards a clean behind branch"
