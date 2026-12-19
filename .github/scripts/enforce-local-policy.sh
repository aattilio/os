#!/bin/bash

set -euo pipefail

# Enforce local's pure-scrolling WM and debloat invariants after merging
# upstream changes or open PRs. Permissive on new upstream features/packages
# unless they reintroduce dock, floating rules, classic tiling, or removed bloat.

repo_root=${1:-.}

# 1. Remove any dock files if upstream reintroduced them, together with the
# test and fixture only the dock had and its menu strings: the local menu no
# longer declares them, so leaving the strings behind would fail the i18n
# orphan check after every sync.
rm -rf \
  "$repo_root/shell/plugins/dock" \
  "$repo_root/bin/omarchy-dock" \
  "$repo_root/bin/omarchy-refresh-dock" \
  "$repo_root/default/hypr/toggles/dock-"*.lua \
  "$repo_root/test/shell.d/dock-test.sh" \
  "$repo_root/test/shell.d/fixtures/dock-menu"
python3 - "$repo_root" <<'PY'
from pathlib import Path
import json
import sys

root = Path(sys.argv[1])
for catalog in sorted((root / "default/i18n").glob("*/menu.json")):
    data = json.loads(catalog.read_text(encoding="utf-8"))
    trimmed = {k: v for k, v in data.items() if not k.startswith("appearance.dock")}
    if trimmed != data:
        catalog.write_text(
            json.dumps(trimmed, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
        )
PY

# 2. Neutralize any float = true rules in default/hypr/apps or windows.lua,
# and ensure the pure-scrolling catch-all rule remains present.
python3 - "$repo_root" <<'PY'
from pathlib import Path
import re
import sys

root = Path(sys.argv[1])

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

base_pkgs = root / "install/omarchy-base.packages"
if base_pkgs.exists():
    blocked = {
        "gnome-keyring",
        "gnome-themes-extra",
        "gnome-disk-utility",
        "papers",
        "omarchy-hyprland-titlebars",
        # The local debloat: the default set is what the maintainer's machine
        # runs (kitty, brave-origin, zed), so upstream must not reintroduce
        # the removed apps through merges.
        "aether", "cliamp", "fantasi", "flowtunes", "foot", "google-chrome",
        "gvfs-mtp", "gvfs-nfs", "gvfs-smb", "hype", "libreoffice-fresh",
        "maplemono-nf-cn-basic", "monologue", "noto-fonts-cjk-vf", "nvim",
        "obsidian", "omacalc", "omacut", "omadisk", "omarchy-ssh-askpass",
        "omasecrets", "omawrite", "pi-coding-agent", "pinta", "plain",
        "signed", "superwhisper-bin", "sway", "terminus-font", "wlroots0.20",
    }
    lines = base_pkgs.read_text().splitlines()
    filtered = [line for line in lines if line.strip() not in blocked]
    if filtered != lines:
        base_pkgs.write_text("\n".join(filtered) + "\n")
PY
