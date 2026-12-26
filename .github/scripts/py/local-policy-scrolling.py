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
