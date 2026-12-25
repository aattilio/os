#!/bin/bash

set -euo pipefail

# Enforce local's pure-scrolling WM and debloat invariants after merging
# upstream changes or open PRs. The removal manifests are declarative: anything
# upstream reintroduces is removed again instead of relying on merge conflicts.

repo_root=${1:-.}
policy_dir="$repo_root/.github/local-policy"
extra_policy_dir=${2:-}

for manifest in removed-paths removed-packages; do
  if [[ ! -f $policy_dir/$manifest ]]; then
    echo "Missing local policy manifest: $policy_dir/$manifest" >&2
    exit 1
  fi
done
if [[ -n $extra_policy_dir && ! -d $extra_policy_dir ]]; then
  echo "Missing extra local policy directory: $extra_policy_dir" >&2
  exit 1
fi

python3 - "$repo_root" "$extra_policy_dir" <<'PY'
from pathlib import Path, PurePosixPath
import glob
import json
import re
import runpy
import shutil
import sys

root = Path(sys.argv[1])
policy = root / ".github/local-policy"
extra_policy = Path(sys.argv[2]) if len(sys.argv) > 2 and sys.argv[2] else None


def entries(name):
    result = []
    manifests = [policy / name]
    if extra_policy is not None:
        manifests.append(extra_policy / name)
    for manifest in manifests:
        if not manifest.exists():
            continue
        for raw in manifest.read_text(encoding="utf-8").splitlines():
            line = raw.strip()
            if not line or line.startswith("#"):
                continue
            path = PurePosixPath(line)
            if path.is_absolute() or ".." in path.parts:
                raise SystemExit(f"Unsafe path in {manifest}: {line}")
            result.append(line)
    return result


def targets_for(line):
    if glob.has_magic(line):
        return list(root.glob(line))
    return [root / line]


def remove_target(target):
    if target.is_symlink() or target.is_file():
        target.unlink()
    elif target.is_dir():
        shutil.rmtree(target)


# 1. Keep every locally removed path absent, including whole directory trees.
for line in entries("removed-paths"):
    for target in targets_for(line):
        remove_target(target)

# Dock toggles use a prefix rather than one fixed filename.
for toggle in (root / "default/hypr/toggles").glob("dock-*.lua"):
    toggle.unlink()

menu = root / "default/omarchy/omarchy-menu.jsonc"
if menu.exists():
    lines = menu.read_text(encoding="utf-8").splitlines(keepends=True)
    # The downstream has no release-channel rows at all, rather than hidden
    # rows that would still leave channel commands and translations behind.
    lines = [
        line for line in lines
        if not re.match(r'\s*"update\.channel(?:\.[^"]+)?"\s*:', line)
    ]
    updated = "".join(lines)
    if updated != menu.read_text(encoding="utf-8"):
        menu.write_text(updated, encoding="utf-8")

# The local menu no longer declares dock or channel strings; leaving them
# behind would fail the i18n orphan check after every sync.
for catalog in sorted((root / "default/i18n").glob("*/menu.json")):
    data = json.loads(catalog.read_text(encoding="utf-8"))
    trimmed = {
        k: v for k, v in data.items()
        if not k.startswith("appearance.dock") and not k.startswith("update.channel") and
        not k.startswith("update.config.dock")
    }
    if trimmed != data:
        catalog.write_text(
            json.dumps(trimmed, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
        )

# Prune the corresponding manifest units too, so a later translation sync does
# not resurrect deleted channel or dock rows as pending work.
manifest_path = root / "default/i18n/translation-manifest.json"
if manifest_path.exists():
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    changed = False
    for units in manifest.values():
        if not isinstance(units, dict):
            continue
        for unit in list(units):
            if unit.startswith("menu:update.channel") or unit.startswith("menu:update.config.dock"):
                del units[unit]
                changed = True
    if changed:
        manifest_path.write_text(
            json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
        )

# A local-wins menu merge and an upstream catalog merge can select different
# labels. Refresh the English source from the merged menu before publishing.
english_menu = root / "default/i18n/en/menu.json"
if menu.exists() and english_menu.exists():
    i18n = runpy.run_path(str(root / "scripts/i18n-sync.py"))
    expected, current = i18n["menu_catalog_stale"](root)
    if expected != current:
        i18n["write_json"](english_menu, expected, sort_keys=False)

# 2. Keep every locally removed package out of every platform package list.
blocked = set(entries("removed-packages"))
for manifest in sorted((root / "install").rglob("*.packages")):
    lines = manifest.read_text(encoding="utf-8").splitlines()
    filtered = [line for line in lines if line.strip() not in blocked]
    if filtered != lines:
        manifest.write_text("\n".join(filtered) + "\n", encoding="utf-8")

# Verify the invariants before a caller is allowed to publish the branch.
for line in entries("removed-paths"):
    for target in targets_for(line):
        if target.exists() or target.is_symlink():
            raise SystemExit(f"Removed path is still present: {line}")
if any((root / "default/hypr/toggles").glob("dock-*.lua")):
    raise SystemExit("A dock toggle is still present")
for manifest in sorted((root / "install").rglob("*.packages")):
    remaining = blocked.intersection(
        line.strip() for line in manifest.read_text(encoding="utf-8").splitlines()
    )
    if remaining:
        raise SystemExit(f"Removed packages remain in {manifest}: {sorted(remaining)}")
PY

python3 - "$repo_root" <<'PY'
from pathlib import Path
import re
import sys

root = Path(sys.argv[1])

# Neutralize any float = true rules in default/hypr/apps or windows.lua,
# and ensure the pure-scrolling catch-all rule remains present.
for lua_path in sorted((root / "default/hypr/apps").glob("*.lua")):
    text = lua_path.read_text()
    updated = re.sub(r"\bfloat\s*=\s*true\b", "float = false", text)
    if updated != text:
        lua_path.write_text(updated)

windows_lua = root / "default/hypr/windows.lua"
if windows_lua.exists():
    text = windows_lua.read_text()
    rule = 'o.window(".*", { float = false })'
    if rule not in text:
        if not text.endswith("\n"):
            text += "\n"
        text += f"\n-- Pure scrolling WM: keep every window (including dialogs) tiled in the scrolling layout.\n{rule}\n"
        windows_lua.write_text(text)

env_file = root / "default/uwsm/env.d/10-omarchy"
if env_file.exists():
    text = env_file.read_text()
    updated = re.sub(
        r'^export OMARCHY_WORKSPACE_LAYOUTS=.*$',
        'export OMARCHY_WORKSPACE_LAYOUTS="${OMARCHY_WORKSPACE_LAYOUTS:-scrolling}"',
        text,
        flags=re.MULTILINE,
    )
    if updated != text:
        env_file.write_text(updated)

# No application gets a compositor titlebar, including transient update and
# installer windows that float regardless of the saved workspace layout. Keep
# the upstream workspace machinery, but make its plugin availability gate fail
# so it neither loads hyprbars nor re-enables it after a config reload.
workspace_modes = root / "default/hypr/workspace-modes.lua"
if workspace_modes.exists():
    text = workspace_modes.read_text()
    updated = re.sub(
        r'local function titlebars_installed\(\)\n.*?\nend',
        'local function titlebars_installed()\n  return false\nend',
        text,
        count=1,
        flags=re.DOTALL,
    )
    if updated != text:
        workspace_modes.write_text(updated)
PY
